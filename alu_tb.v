
`timescale 1ns/1ps

module alu_tb;

    // Input declarations
    reg [7:0] A;
    reg [7:0] B;
    reg [2:0] opcode;

    // Output declarations
    wire [7:0] result;
    wire carry;
    wire overflow;
    wire zero;
    wire negative;

    // Verification counters
    integer passed = 0;
    integer failed = 0;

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

    // Self-checking verification task
    task check_result;

        input [7:0] expected_result;
        input expected_carry;
        input expected_overflow;
        input expected_zero;
        input expected_negative;

        begin
            if ((result === expected_result) &&
                (carry === expected_carry) &&
                (overflow === expected_overflow) &&
                (zero === expected_zero) &&
                (negative === expected_negative))
            begin
                passed = passed + 1;

                $display("PASS: Opcode=%b A=%0d B=%0d Result=%0d",
                         opcode, A, B, result);
            end
            else
            begin
                failed = failed + 1;

                $display("FAIL: Opcode=%b A=%0d B=%0d",
                         opcode, A, B);

                $display("Actual:   Result=%0d C=%b V=%b Z=%b N=%b",
                         result, carry, overflow, zero, negative);

                $display("Expected: Result=%0d C=%b V=%b Z=%b N=%b",
                         expected_result, expected_carry,
                         expected_overflow, expected_zero,
                         expected_negative);
            end
        end

    endtask

    // Test stimulus
    initial begin

        // Waveform generation
        $dumpfile("alu.vcd");
        $dumpvars(0, alu_tb);

        $display("----- ALU OPERATION VERIFICATION -----");

        A = 8'd10;
        B = 8'd5;

        // Test 1: Addition
        opcode = 3'b000;
        #10;
        check_result(8'd15, 0, 0, 0, 0);

        // Test 2: Subtraction
        opcode = 3'b001;
        #10;
        check_result(8'd5, 1, 0, 0, 0);

        // Test 3: AND
        opcode = 3'b010;
        #10;
        check_result(8'd0, 0, 0, 1, 0);

        // Test 4: OR
        opcode = 3'b011;
        #10;
        check_result(8'd15, 0, 0, 0, 0);

        // Test 5: XOR
        opcode = 3'b100;
        #10;
        check_result(8'd15, 0, 0, 0, 0);

        // Test 6: NOT
        opcode = 3'b101;
        #10;
        check_result(8'd245, 0, 0, 0, 1);

        // Test 7: Left Shift
        opcode = 3'b110;
        #10;
        check_result(8'd20, 0, 0, 0, 0);

        // Test 8: Right Shift
        opcode = 3'b111;
        #10;
        check_result(8'd5, 0, 0, 0, 0);

        $display("----- FLAG VERIFICATION -----");

        // Test 9: Addition Carry and Zero
        A = 8'd255;
        B = 8'd1;
        opcode = 3'b000;
        #10;
        check_result(8'd0, 1, 0, 1, 0);

        // Test 10: Addition Overflow
        A = 8'd127;
        B = 8'd1;
        opcode = 3'b000;
        #10;
        check_result(8'd128, 0, 1, 0, 1);

        // Test 11: Subtraction Borrow
        A = 8'd5;
        B = 8'd10;
        opcode = 3'b001;
        #10;
        check_result(8'd251, 0, 0, 0, 1);

        // Test 12: Subtraction Overflow
        A = 8'd128;
        B = 8'd1;
        opcode = 3'b001;
        #10;
        check_result(8'd127, 1, 1, 0, 0);

        // Test 13: Left Shift Carry
        A = 8'd128;
        B = 8'd0;
        opcode = 3'b110;
        #10;
        check_result(8'd0, 1, 0, 1, 0);

        // Test 14: Right Shift Carry
        A = 8'd5;
        B = 8'd0;
        opcode = 3'b111;
        #10;
        check_result(8'd2, 1, 0, 0, 0);

        // Final verification summary
        $display("----- VERIFICATION SUMMARY -----");
        $display("Total Tests  = %0d", passed + failed);
        $display("Total Passed = %0d", passed);
        $display("Total Failed = %0d", failed);

        if (failed == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("VERIFICATION FAILED!");

        $finish;

    end

endmodule
