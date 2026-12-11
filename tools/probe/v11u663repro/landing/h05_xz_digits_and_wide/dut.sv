module top #(parameter logic [3:0] P = 4'b1x0z, parameter bit [39:0] Q = 40'hAB_CDEF_0123)(output logic [3:0] o, output logic [39:0] p);
  for (genvar i = 0; i < 4; i++) begin : g
    assign o[i] = P[i];
  end
  for (genvar j = 0; j < 40; j += 13) begin : h
    assign p[j] = Q[j];
  end
endmodule
