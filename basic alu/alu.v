module alu #(parameter DATA_WIDTH = 8) (
    input wire [DATA_WIDTH-1:0] A,
    input wire [DATA_WIDTH-1:0] B,
    input wire [2:0] operation,
    input wire carry_in,
    input wire clock,
    input wire reset,

    output reg [DATA_WIDTH-1:0] result,
    output reg carry_out,
    output reg overflow
);

  // Internal signals
  reg [DATA_WIDTH:0] sum;  // For addition/subtraction

  // Define operation codes
  localparam ADD = 3'b000;
  localparam SUB = 3'b001;
  localparam AND = 3'b010;
  localparam OR  = 3'b011;
  localparam NOT = 3'b100;

  always @(posedge clock or posedge reset) begin
    if (reset) begin
      result <= 0;
      carry_out <= 0;
      overflow <= 0;
    end else begin
      case (operation)
        ADD: begin
          {carry_out, sum[DATA_WIDTH-1:0]} = A + B + carry_in; // Full adder
          result = sum[DATA_WIDTH-1:0];
          overflow = (A[DATA_WIDTH-1] == B[DATA_WIDTH-1]) && (A[DATA_WIDTH-1] != result[DATA_WIDTH-1]); // Check for overflow
        end
        SUB: begin
          {carry_out, sum[DATA_WIDTH-1:0]} = A - B - carry_in; // Subtraction using 2's complement
          result = sum[DATA_WIDTH-1:0];
          carry_out = ~carry_out; // Carry out is inverted for subtraction
          overflow = (A[DATA_WIDTH-1] != B[DATA_WIDTH-1]) && (A[DATA_WIDTH-1] != result[DATA_WIDTH-1]); // Check for overflow
        end
        AND: begin
          result = A & B;
          carry_out = 0;
          overflow = 0;
        end
        OR: begin
          result = A | B;
          carry_out = 0;
          overflow = 0;
        end
        NOT: begin
          result = ~A;
          carry_out = 0;
          overflow = 0;
        end
        default: begin
          result = 0; // Default to zero
          carry_out = 0;
          overflow = 0;
        end
      endcase
    end
  end

endmodule