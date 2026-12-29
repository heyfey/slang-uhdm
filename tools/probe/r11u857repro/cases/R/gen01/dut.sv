// GENNAME (Verilator t_tri_ifbegin, Unisim BUFR): an unnamed generate-if
// nested in an unnamed generate-if; golden genblk2, ours genblk1
module top(output o, input a);
  parameter P = 1;
  if (P) begin : outer
    wire w = a;
    if (P) begin
      reg r = 1'b0;
      always @* r = w;
      if (P)
        assign o = r;
    end
  end
endmodule
