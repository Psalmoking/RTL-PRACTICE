module ALU_16B (
    input wire [15:0] A,
    input wire [15:0] B,
    input wire [3:0] ALU_FUN,
    input wire clk,
    output reg [15:0] ALU_OUT,
    output reg carry_flag,
    arith_flag,
    logic_flag,
    cmp_flag,
    shift_flag
);

  always @(*) begin
    carry_flag <= 0;
    arith_flag <= 0;
    logic_flag <= 0;
    cmp_flag   <= 0;
    shift_flag <= 0;

    case (ALU_FUN)
      // ARITHMETIC: UNSIGNED ADDITION
      4'b0000: begin
        {carry_flag, ALU_OUT} <= A + B;
        arith_flag <= 1'b1;
      end

      // ARITHMETIC: UNSIGNED SUBTRACTION
      4'b0001: begin
        {carry_flag, ALU_OUT} <= A - B;
        arith_flag <= 1'b1;
      end

      // ARITHMETIC: UNSIGNED MULTIPLICATION
      4'b0010: begin
        ALU_OUT <= A * B;
        arith_flag <= 1'b1;
      end

      // ARITHMETIC: UNSIGNED DIVISION
      4'b0011: begin
        ALU_OUT <= A / B;
        arith_flag <= 1'b1;
      end

      // LOGIC: AND
      4'b0100: begin
        ALU_OUT <= A & B;
        logic_flag <= 1'b1;
      end

       // LOGIC: OR
      4'b0101: begin
        ALU_OUT <= A | B;
        logic_flag <= 1'b1;
      end

      // DEFAULT CASE: to handle the cases not covered
      default: ALU_OUT <= 16'b0;
    endcase
  end
endmodule
