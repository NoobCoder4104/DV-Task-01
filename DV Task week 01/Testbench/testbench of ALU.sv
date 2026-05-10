// Code your testbench here
// or browse Examples
module tb_alu;

    parameter WIDTH = 8;

    logic [WIDTH-1:0] A;
    logic [WIDTH-1:0] B;
    logic [2:0] opcode;

    logic [WIDTH-1:0] result;
    logic zero;
    logic carry;
    logic overflow;
    logic negative;

    // Instantiate DUT (Device Under Test)
    alu #(WIDTH) dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .zero(zero),
        .carry(carry),
        .overflow(overflow),
        .negative(negative)
    );

    // Test sequence
    initial begin
        
        $display("-----------------------------------------------------------");
        $display(" A   B   OPCODE   RESULT   Z   C   O   N");
        $display("-----------------------------------------------------------");

        // Test 1: ADD
        A = 8'd5;  
        B = 8'd3;  
        opcode = 3'b000;
        #10;
        $display("%d   %d    %b      %d      %b   %b   %b   %b",
                  A, B, opcode, result, zero, carry, overflow, negative);

        // Test 2: SUB
        A = 8'd5;
        B = 8'd8;
        opcode = 3'b001;
        #10;
        $display("%d   %d    %b      %d      %b   %b   %b   %b",
                  A, B, opcode, result, zero, carry, overflow, negative);

        // Test 3: AND
        A = 8'd6;  
        B = 8'd3;  
        opcode = 3'b010;
        #10;
        $display("%d   %d    %b      %d      %b   %b   %b   %b",
                  A, B, opcode, result, zero, carry, overflow, negative);

        // Test 4: OR
        opcode = 3'b011;
        #10;
        $display("%d   %d    %b      %d      %b   %b   %b   %b",
                  A, B, opcode, result, zero, carry, overflow, negative);

        // Test 5: XOR
        opcode = 3'b100;
        #10;
        $display("%d   %d    %b      %d      %b   %b   %b   %b",
                  A, B, opcode, result, zero, carry, overflow, negative);

        // Test 6: Shift Left
        A = 8'd4;
        opcode = 3'b101;
        #10;
        $display("%d   %d    %b      %d      %b   %b   %b   %b",
                  A, B, opcode, result, zero, carry, overflow, negative);

        // Test 7: Shift Right
        opcode = 3'b110;
        #10;
        $display("%d   %d    %b      %d      %b   %b   %b   %b",
                  A, B, opcode, result, zero, carry, overflow, negative);

        // Test 8: Compare
        A = 8'd2;
        B = 8'd5;
        opcode = 3'b111;
        #10;
        $display("%d   %d    %b      %d      %b   %b   %b   %b",
                  A, B, opcode, result, zero, carry, overflow, negative);

        $display("-----------------------------------------------------------");

        $finish;
    end

endmodule