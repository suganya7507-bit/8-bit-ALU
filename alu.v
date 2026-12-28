module alu(
    input [7:0] A,
    input [7:0] B,
    input [2:0] opcode,

    output reg [7:0] result,
    output reg carry,
    output reg overflow,
    output zero,
    output negative
);

    always @(*) begin
        carry = 1'b0;
        overflow = 1'b0;
        case(opcode)
            3'b000: begin
                {carry, result} = {1'b0, A} + {1'b0, B};
                overflow = (A[7] == B[7]) && (A[7] != result[7]);
                end
            3'b001: begin
                result = A - B;
                carry = (A >= B);
                overflow = (A[7] != B[7]) && (A[7] != result[7]);
                end
            3'b010: result = A & B;
            3'b011: result = A | B;
            3'b100: result = A ^ B;
            3'b101: result = ~A;
            3'b110: begin
                result = A << 1;
                carry = A[7];
            end
            3'b111: begin
                result = A >> 1;
                carry = A[0];
end
            
        default: result = 8'b00000000;



        endcase
    end
assign zero = (result == 8'b00000000);
assign negative = result[7];

endmodule