module leaf #(parameter logic [3:0][1:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module mid #(parameter logic [3:0] K = 4'h3) (output logic [7:0] o);
  localparam logic [3:0][1:0] T = {K, 4'h5};
  leaf #(.P(T)) u (.o(o));
endmodule
module top (output logic [7:0] a, b);
  mid m0 (.o(a));
  mid #(.K(4'hC)) m1 (.o(b));
endmodule
