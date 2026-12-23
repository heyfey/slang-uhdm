typedef reg [7:0] r_t;
module top(output logic o);
  reg m [8];
  r_t t [4];
  integer k [2];
  initial begin
    foreach (m[i]) m[i] = 1'b0;
    foreach (t[i]) t[i] = 8'd0;
    foreach (k[i]) k[i] = 0;
  end
  assign o = 1'b0;
endmodule
