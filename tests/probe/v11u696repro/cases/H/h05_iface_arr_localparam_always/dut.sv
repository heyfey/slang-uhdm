interface fi; logic [3:0] v; endinterface
module top (input logic [3:0] d, output logic y);
  localparam int L = 2;
  fi r [3] ();
  always_comb begin
    r[L].v[2] = d[2];
    y = r[L].v[2];
  end
endmodule
