package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b10};
endpackage
module dut;
  logic [3:0] r;
  initial begin
    r = p1::X;
    $display("%h", p1::X);
  end
endmodule
