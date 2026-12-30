`timescale 1us / 1ns

module tb_ALU_16B ();
  reg clk;
  reg [15:0] A, B;
  reg  [ 3:0] ALU_FUN;
  wire [15:0] ALU_OUT;
  wire carry_flag, arith_flag, logic_flag, cmp_flag, shift_flag;

  ALU_16B DUT (
      .clk(clk),
      .A(A),
      .B(B),
      .ALU_FUN(ALU_FUN),
      .ALU_OUT(ALU_OUT),
      .carry_flag(carry_flag),
      .arith_flag(arith_flag),
      .logic_flag(logic_flag),
      .cmp_flag(cmp_flag),
      .shift_flag(shift_flag)
  );

  always #5 clk = ~clk;

  initial begin
    // Initialize values
    A = 16'b1000_1111_0000_0000;
    B = 16'b1111_0000_1111_0100;
    $display("ALU TEST\n");
    $monitor(
        "A:%b; B:%b; ALU_FUN:%b; ALU_OUT:%b;\nCarry Flag:%b; Arith Flag:%b; Logic Flag:%b; Comp Flag:%b; Shift Flag:%b",
        A, B, ALU_FUN, ALU_OUT, carry_flag, arith_flag, logic_flag, cmp_flag, shift_flag);

    $display("\nTEST UNSIGNED ADDITION");
    ALU_FUN = 4'b0000;
    #10;

    $display("\nTEST UNSIGNED SUBTRACTION");
    A = 16'b1000_0000_0000_1110;
    B = 16'b0001_0000_0000_1111;
    ALU_FUN = 4'b0001;
    #10;

    $display("\nTEST UNSIGNED MULTIPLICATION");
    A = 16'b0000_0000_0000_0101;
    B = 16'b0000_0000_0000_0011;
    ALU_FUN = 4'b0010;
    #10;

    $display("\nTEST UNSIGNED DIVISION");
    A = 16'b0000_0000_0000_1111;
    B = 16'b0000_0000_0000_0011;
    ALU_FUN = 4'b0011;
    #10;

    $display("\nTEST LOGIC: AND");
    A = 16'b0000_0000_0000_1111;
    B = 16'b0000_0000_0000_0011;
    ALU_FUN = 4'b0100;
    #10;

     $display("\nTEST LOGIC: OR");
    A = 16'b0000_0000_0000_1111;
    B = 16'b0000_0000_0000_0011;
    ALU_FUN = 4'b0101;
    #10;

    $finish;
  end

endmodule
