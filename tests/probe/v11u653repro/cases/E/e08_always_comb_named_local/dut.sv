module top(output logic [3:0] o);
  always_comb begin : blk
    enum logic [1:0] {BM0, BM1} [1:0] bl;
    bl = '0;
    o = bl;
  end
endmodule
