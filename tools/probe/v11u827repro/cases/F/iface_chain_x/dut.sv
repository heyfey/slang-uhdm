interface leaf_if #(parameter int W = 2, parameter logic [W-1:0] RV = '1) ();
  logic [W-1:0] v;
  assign v = RV;
endinterface
interface mid_if #(parameter int W = 2, parameter logic [W-1:0] RV = '1) ();
  leaf_if #(.W(W), .RV(RV)) u_l ();
endinterface
module dut (output logic [1:0] o);
  mid_if #(.W(2), .RV('x)) u_m ();
  assign o = u_m.u_l.v;
endmodule
