module top;
  reg a, b;
  initial begin
    force {a, b} = 2'b01;
    release {a, b};
  end
endmodule
