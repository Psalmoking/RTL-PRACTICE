module tbLogicalOperators ();
  reg clk;
  reg a, b;
  reg [2:0] A, B;
  wire out1, out2, OUT1, OUT2;

  LogicalOperators dut (
      .a(a),
      .b(b),
      .A(A),
      .B(B),
      .out1(out1),
      .out2(out2),
      .OUT1(OUT1),
      .OUT2(OUT2)
  );

  always #5 clk = ~clk;

  initial begin
    $monitor("a = %b, b = %b, out1 = %b, out2 = %b \nA = %b, B = %b, OUT1 = %b, OUT2 = %b", a, b,
             out1, out2, A, B, OUT1, OUT2);

    $display("\nCase 1");
    a = 1'b1;
    b = 1'b1;
    A = 3'b101;
    B = 3'b010;
    #10;

    $finish;
  end


endmodule
