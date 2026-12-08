interface ifc #(parameter int N = 3) ();
  logic [N-1:0] s;
  logic o;
  always_comb begin
    o = 1'b0;
    foreach (s[i]) o |= s[i];
  end
endinterface
module dut (output logic o);
  ifc #(.N(4)) u ();
  assign o = u.o;
endmodule
