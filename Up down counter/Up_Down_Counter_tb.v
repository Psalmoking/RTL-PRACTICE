`timescale 1ns / 1ps
;

module Up_Down_Counter_tb ();

  reg [4:0] IN_tb;
  reg Load_tb;
  reg Up_tb;
  reg Down_tb;
  reg CLK_tb;
  wire High_tb;
  wire Low_tb;
  wire [4:0] Counter_tb;

  Up_Down_Counter DUT (
      .IN(IN_tb),
      .Load(Load_tb),
      .Up(Up_tb),
      .Down(Down_tb),
      .CLK(CLK_tb),
      .High(High_tb),
      .Low(Low_tb),
      .Counter(Counter_tb)
  );

  always #5 CLK_tb = ~CLK_tb;

  initial begin
    $dumpfile("count.vcd");
    $dumpvars;
    $monitor("IN: %b, Load: %b, Up: %b, Down: %b, CLK: %b, High: %b, Low: %b, Counter: %b, Time: ",
             IN_tb, Load_tb, Up_tb, Down_tb, CLK_tb, High_tb, Low_tb, Counter_tb, $time);
    IN_tb   = 5'b01000;
    CLK_tb  = 1'b0;
    Load_tb = 1'b0;
    Up_tb   = 1'b0;
    Down_tb = 1'b0;

    $display("TEST CASE 1: Load Input");
    #10;
    Load_tb = 1'b1;
    #10;

    $display("TEST CASE 2: Test decrement");
    Load_tb = 1'b0;
    Down_tb = 1'b1;
    #120;

    $display("TEST CASE 3: Test increment");
    Down_tb = 1'b0;
    Up_tb   = 1'b1;
    #400;
    $stop;
  end
endmodule
