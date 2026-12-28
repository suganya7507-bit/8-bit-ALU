
`timescale 1ns/1ps

module alu_exhaustive_tb;

    reg [7:0] A, B;
    reg [2:0] opcode;

    wire [7:0] result;
    wire carry, overflow, zero, negative;

    // Expected outputs
    reg [7:0] exp_result;
    reg exp_carry;
    reg exp_overflow;
    reg exp_zero;
    reg exp_negative;

    // Loop variables and counters
    integer i, j, k;
    integer passed = 0;
    integer failed = 0;

    // Reference model variables
    integer unsigned_result;
    integer signed_A;
    integer signed_B;
    integer signed_result;

    // DUT instantiation
    alu dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .carry(carry),
        .overflow(overflow),
        .zero(zero),
        .negative(negative)
    );

    initial begin

        $display("Starting exhaustive ALU verification...");

        // Test every opcode
        for (k = 0; k < 8; k = k + 1) begin

            // Test every value of A
            for (i = 0; i < 256; i = i + 1) begin

                // Test every value of B
                for (j = 0; j < 256; j = j + 1) begin

                    A = i;
                    B = j;
                    opcode = k;

                    exp_carry = 0;
                    exp_overflow = 0;

                    // Convert to signed decimal
                    signed_A = $signed(A);
                    signed_B = $signed(B);

                    // Reference model
                    case (opcode)

                        3'b000: begin
                            unsigned_result = i + j;
                            exp_result = unsigned_result;
                            exp_carry = (unsigned_result > 255);

                            signed_result = signed_A + signed_B;
                            exp_overflow = (signed_result > 127 ||
                                            signed_result < -128);
                        end

                        3'b001: begin
                            unsigned_result = i - j;
                            exp_result = unsigned_result;
                            exp_carry = (unsigned_result >= 0);

                            signed_result = signed_A - signed_B;
                            exp_overflow = (signed_result > 127 ||
                                            signed_result < -128);
                        end

                        3'b010: exp_result = A & B;

                        3'b011: exp_result = A | B;

                        3'b100: exp_result = A ^ B;

                        3'b101: exp_result = 255 - i;

                        3'b110: begin
                            exp_result = (i * 2) % 256;
                            exp_carry = (i >= 128);
                        end

                        3'b111: begin
                            exp_result = i / 2;
                            exp_carry = i % 2;
                        end

                        default: exp_result = 0;

                    endcase

                    exp_zero = (exp_result == 0);
                    exp_negative = (exp_result >= 128);

                    // Allow simulation updates
                    #1;

                    // Compare all five outputs
                    if ((result === exp_result) &&
                        (carry === exp_carry) &&
                        (overflow === exp_overflow) &&
                        (zero === exp_zero) &&
                        (negative === exp_negative))
                    begin
                        passed = passed + 1;
                    end
                    else begin
                        failed = failed + 1;

                        // Print only first 10 failures
                        if (failed <= 10) begin

                            $display("FAIL: Opcode=%b A=%0d B=%0d",
                                     opcode, A, B);

                            $display("Actual: R=%0d C=%b V=%b Z=%b N=%b",
                                     result, carry, overflow,
                                     zero, negative);

                            $display("Expected: R=%0d C=%b V=%b Z=%b N=%b",
                                     exp_result, exp_carry,
                                     exp_overflow, exp_zero,
                                     exp_negative);
                        end
                    end

                end
            end

            $display("Completed opcode %b", opcode);

        end

        // Final verification summary
        $display("----------------------------------");
        $display("EXHAUSTIVE VERIFICATION SUMMARY");
        $display("----------------------------------");
        $display("Total Tests  = %0d", passed + failed);
        $display("Total Passed = %0d", passed);
        $display("Total Failed = %0d", failed);

        if (failed == 0)
            $display("ALL TESTS PASSED SUCCESSFULLY!");
        else
            $display("VERIFICATION FAILED!");

        $finish;

    end

endmodule
