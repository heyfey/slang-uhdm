module top;
  reg a, b;
  initial begin
    assign {a, b} = 2'b01;
    deassign {a, b};
  end
endmodule
