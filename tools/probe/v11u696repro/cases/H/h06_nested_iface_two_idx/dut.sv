interface inner; logic [3:0] v; endinterface
interface outer; inner in [2] (); endinterface
module top (input logic [3:0] d, output logic y [2][2]);
  outer o [2] ();
  for (genvar i = 0; i < 2; ++i) begin : g
    for (genvar j = 0; j < 2; ++j) begin : h
      assign o[i].in[j].v = d;
      assign y[i][j] = o[i].in[j].v[0];
    end
  end
endmodule
