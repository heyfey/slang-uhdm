interface bus #(parameter int W = 5);
  logic [W-1:0] data;
endinterface
module top (output logic z);
  bus #(.W(6)) bi ();
  assign bi.data = '1;
  always_comb begin z = 0; foreach (bi.data[k]) z ^= bi.data[k]; end
endmodule
