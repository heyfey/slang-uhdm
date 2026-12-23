module top #(parameter bit EN = 1'b1) (input logic [7:0] x, output logic [7:0] o, output logic [7:0] q, output logic [7:0] s [2]);
  logic [7:0] v;
  logic [7:0] u;
  wire  [7:0] n;
  logic [7:0] a [2];
  if (EN) begin : g
    always_comb begin
      v = '0;
      v[7] = x[0];
      a = '{default: '0};
      a[1] = x;
    end
    assign n[3:0] = x[3:0];
  end
  if (EN) begin : h
    always_comb begin
      u = v;
      u[1] = n[0];
    end
    assign n[7:4] = x[7:4];
  end
  assign o = v;
  assign q = u;
  assign s = a;
endmodule
