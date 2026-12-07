package p;
  class c;
    logic [2:0] e;
    static logic [2:0] se;
    task t(input logic [7:0] v, output logic [2:0] r);
      logic [2:0] q;
      r = 3'b0;
      begin
        q[0] = v[1];
        if (q != '0) r = 3'b1;
      end
    endtask
  endclass
endpackage
module dut(input logic [7:0] d, output logic [2:0] o);
  import p::*;
  c h;
  logic [2:0] oo; initial begin h = new(); h.t(d, oo); end assign o = oo;
endmodule
