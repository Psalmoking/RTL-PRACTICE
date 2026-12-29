module Up_Down_Counter (
    input wire [4:0] IN,
    input wire Load,
    input wire Up,
    input wire Down,
    input wire CLK,
    output wire High,
    output wire Low,
    output reg [4:0] Counter
);
  always @(posedge CLK) begin
    if (Load) begin
      Counter <= IN;
    end else begin
      if (Down) begin
        if (Counter > 0) Counter <= Counter - 5'b00001;
      end else if (Up) begin
        if (Counter < 5'b11111) Counter <= Counter + 5'b00001;
      end else begin
        Counter <= Counter;
      end
    end
  end

  assign High = (Counter == 5'b11111);
  assign Low  = (Counter == 5'b00000);
endmodule
