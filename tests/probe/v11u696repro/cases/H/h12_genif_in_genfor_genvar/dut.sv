interface fi; logic [3:0] v; endinterface
module top (input logic [3:0] d, output logic y [3]);
  fi r [3] ();
  for (genvar i = 0; i < 3; ++i) begin : g
    if (i > 0) begin : t
      assign r[i].v = d;
      assign y[i] = r[i].v[1];
    end else begin : e
      assign r[i].v = ~d;
      assign y[i] = r[i].v[2];
    end
  end
endmodule
