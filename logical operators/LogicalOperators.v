module LogicalOperators (
    input wire clk,
    input wire a,
    input wire b,
    input wire [2:0] A,
    input wire [2:0] B,
    output wire out1,
    output wire out2,
    output wire OUT1,
    output wire OUT2
);

  assign out1 = (a & b) ? 1'b1 : 1'b0;
  assign out2 = (a && b) ? 1'b1 : 1'b0;
  assign OUT1 = (A & B) ? 1'b1 : 1'b0;
  assign OUT2 = (A && B) ? 1'b1 : 1'b0;

endmodule
