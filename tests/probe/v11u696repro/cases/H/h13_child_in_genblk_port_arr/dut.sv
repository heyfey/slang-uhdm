interface fi; logic [3:0] v; modport rx (input v); endinterface
module c #(parameter int K = 0) (fi.rx a [2], output logic o);
  assign o = a[K].v[3];
endmodule
module top (input logic [3:0] d, output logic y [3]);
  fi r [2] ();
  assign r[0].v = d;
  assign r[1].v = ~d;
  for (genvar i = 0; i < 3; ++i) begin : g
    c #(.K(i % 2)) u (.a(r), .o(y[i]));
  end
endmodule
