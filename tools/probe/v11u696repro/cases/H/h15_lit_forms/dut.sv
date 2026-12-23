interface fi; logic [3:0] v; endinterface
module top (input logic [3:0] d, output logic y, z, w);
  fi r [3] ();
  for (genvar i = 0; i < 3; ++i) begin : g
    assign r[i].v = d;
  end
  assign y = r[2'd1].v[0];
  assign z = r['d2].v[0];
  assign w = r[1].v[0];
endmodule
