module alu_tb;

  localparam DATA_WIDTH = 8;

  // Signals
  reg [DATA_WIDTH-1:0] A_tb;
  reg [DATA_WIDTH-1:0] B_tb;
  reg [2:0] operation_tb;
  reg carry_in_tb;
  reg clock_tb;
  reg reset_tb;

  wire [DATA_WIDTH-1:0] result_tb;
  wire carry_out_tb;
  wire overflow_tb;

  // Instantiate the ALU
  alu #( .DATA_WIDTH(DATA_WIDTH) ) alu_inst (
    .A(A_tb),
    .B(B_tb),
    .operation(operation_tb),
    .carry_in(carry_in_tb),
    .clock(clock_tb),
    .reset(reset_tb),
    .result(result_tb),
    .carry_out(carry_out_tb),
    .overflow(overflow_tb)
  );

  // Clock generation
  always #5 clock_tb = ~clock_tb;

  // Test sequence
  initial begin

     $dumpfile("wave.vcd");        // create VCD file
    $dumpvars(0, alu_tb);
    
    clock_tb = 0;
    reset_tb = 1;
    A_tb = 0;
    B_tb = 0;
    operation_tb = 3'b000;
    carry_in_tb = 0;

    // Reset
    #10 reset_tb = 0;

    // Test ADD
    operation_tb = 3'b000;
    A_tb = 8'd5; B_tb = 8'd3; carry_in_tb = 0;
    #10;
    $display("ADD: A = %d, B = %d, Result = %d, Carry = %b, Overflow = %b", A_tb, B_tb, result_tb, carry_out_tb, overflow_tb);

    // ADD with Carry
    A_tb = 8'd255; B_tb = 8'd1; carry_in_tb = 1;
    #10;
    $display("ADD with Carry: A = %d, B = %d, Carry_in = %b, Result = %d, Carry = %b, Overflow = %b", A_tb, B_tb, carry_in_tb, result_tb, carry_out_tb, overflow_tb);

    // SUB
    operation_tb = 3'b001;
    A_tb = 8'd10; B_tb = 8'd5; carry_in_tb = 0;
    #10;
    $display("SUB: A = %d, B = %d, Result = %d, Carry = %b, Overflow = %b", A_tb, B_tb, result_tb, carry_out_tb, overflow_tb);

    // SUB with Borrow
    A_tb = 8'd5; B_tb = 8'd10;
    #10;
    $display("SUB with Borrow: A = %d, B = %d, Result = %b, Carry = %b, Overflow = %b", A_tb, B_tb, result_tb, carry_out_tb, overflow_tb);

    // AND
    operation_tb = 3'b010;
    A_tb = 8'b10101010; B_tb = 8'b11001100;
    #10;
    $display("AND: A = %b, B = %b, Result = %b", A_tb, B_tb, result_tb);

    // OR
    operation_tb = 3'b011;
    A_tb = 8'b10101010; B_tb = 8'b11001100;
    #10;
    $display("OR: A = %b, B = %b, Result = %b", A_tb, B_tb, result_tb);

    // NOT
    operation_tb = 3'b100;
    A_tb = 8'b10101010;
    #10;
    $display("NOT: A = %b, Result = %b", A_tb, result_tb);

    // Overflow test
    operation_tb = 3'b000;
    A_tb = 8'd127; B_tb = 8'd1;
    #10;
    $display("OVERFLOW TEST: A= %d, B= %d, Result= %d, Overflow= %b", A_tb, B_tb, result_tb, overflow_tb);

    #10 $finish;
  end

endmodule
