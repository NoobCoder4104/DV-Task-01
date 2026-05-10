// Code your design here
module alu #(
    parameter WIDTH = 8)
  (
    input  logic [WIDTH-1:0] A,
    input  logic [WIDTH-1:0] B,
    input  logic [2:0] opcode,

    output logic [WIDTH-1:0] result,
    output logic zero,
    output logic carry,
    output logic overflow,
    output logic negative
);

logic [WIDTH:0] temp;

always_comb begin
    // Default values
    result   = '0;
    temp     = '0;
    carry    = 1'b0;
    overflow = 1'b0;

    case (opcode)

        3'b000: begin
            // ADD
            temp   = A + B;
            result = temp[WIDTH-1:0];
            carry  = temp[WIDTH];
            overflow = (~(A[WIDTH-1]^B[WIDTH-1])) &
                       (A[WIDTH-1]^result[WIDTH-1]);
        end

        3'b001: begin
            // SUB
            temp   = A - B;
            result = temp[WIDTH-1:0];
            carry  = temp[WIDTH];
            overflow = (A[WIDTH-1]^B[WIDTH-1]) &
                       (A[WIDTH-1]^result[WIDTH-1]);
        end

        3'b010: result = A & B;   // AND
        3'b011: result = A | B;   // OR
        3'b100: result = A ^ B;   // XOR
        3'b101: result = A << 1;  // Shift left
        3'b110: result = A >> 1;  // Shift right
        3'b111: result = (A < B); // Compare

        default: result = '0;
    endcase

    // Status flags
    zero     = (result == 0);
    negative = result[WIDTH-1];
end

endmodule