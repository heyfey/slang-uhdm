primitive pu (output y, input p, input q);
  table
    0 0 : 0;
    0 1 : 0;
    1 0 : 0;
    1 1 : 1;
  endtable
endprimitive
module dut_top #(parameter G = 1);
  wire w0, w1, w2, w3, w4, y, p, q;
  wire [1:0] v;
  if (G) begin : gb
    pu u1 (w0, w1, w2), u2 (.y(w3), .p(w1), .q(w2));
  end
endmodule
