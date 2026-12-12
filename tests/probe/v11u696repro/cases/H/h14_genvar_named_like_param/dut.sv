interface fi; logic [7:0] v; endinterface
module top (input logic [7:0] d, output logic y [2]);
  fi bus_2 [2] ();
  for (genvar idx_1 = 0; idx_1 < 2; idx_1++) begin : blk
    assign bus_2[idx_1].v = d;
    assign y[idx_1] = bus_2[idx_1].v[7];
  end
endmodule
