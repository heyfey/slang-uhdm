package p;
  function automatic logic [7:0] f(logic [7:0] a);
    logic [7:0] val;
    val[3:0] = a[3:0];
    val[7:4] = a[7:4];
    return val;
  endfunction
endpackage
module dut(input logic [7:0] a, output logic [7:0] o); import p::*; assign o = f(a); endmodule
