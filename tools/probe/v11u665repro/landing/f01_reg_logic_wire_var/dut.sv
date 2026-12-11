module top(output logic o);
  reg [7:0] m [4];
  logic [7:0] n [4];
  var reg [7:0] v [4];
  bit [7:0] b [4];
  initial begin
    foreach (m[i]) m[i] = 8'd0;
    foreach (n[i]) n[i] = 8'd0;
    foreach (v[i]) v[i] = 8'd0;
    foreach (b[i]) b[i] = 8'd0;
  end
  assign o = 1'b0;
endmodule
