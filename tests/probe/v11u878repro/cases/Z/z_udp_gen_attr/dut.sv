primitive pk (output y, input p, input q);
  table
    0 0 : 0;
    0 1 : 0;
    1 0 : 0;
    1 1 : 1;
  endtable
endprimitive
module dut_top #(parameter G = 1);
  wire w0, w1, w2;
  if (G) begin : gb
    pk u1 ((* keep *) w0, w1, w2);
  end
endmodule
