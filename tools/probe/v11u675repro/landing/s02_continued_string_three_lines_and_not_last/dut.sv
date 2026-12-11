module ch #(parameter string N = "x") (output logic [7:0] y);
  assign y = 8'd2;
endmodule
module top (output logic [7:0] y, output logic [7:0] z);
  localparam string A = "one \
two \
three";
  localparam string B = {"aa \
bb", "cc"};
  localparam string C = {"dd", "ee \
ff"};
  (* k = "v \
w", m = 1 *) logic q;
  ch #(.N("pp \
qq")) u (.y(y));
  string s;
  initial s = (z == 8'd0) ? "tt \
uu" : "vv";
  assign z = 8'd3;
endmodule
