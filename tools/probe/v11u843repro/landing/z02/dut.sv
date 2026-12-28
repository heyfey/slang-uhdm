module y02 (input logic sel, output logic [63:0] o);
  logic [8*4-1:0] s4;
  logic [8*2-1:0] s2;
  logic [8*8-1:0] s8 = "ab";
  reg [8*3-1:0] r3 = "wxyz";
  wire [8*6-1:0] w6 = "hi";
  wire [15:0] wt = sel ? "ab" : "cd";
  localparam [8*5-1:0] LP = "hello";
  parameter P = "pq";
  logic [8*5-1:0] fromlp;
  logic [23:0] cat;
  string str;
  logic [8*3-1:0] esc;
  assign s4 = "ab";
  assign s2 = "abcd";
  assign fromlp = LP;
  assign cat = {"a", "bc"};
  assign o = {s4, s2, 16'h0};
  initial begin
    str = "abc";
    esc = "x\ny";
  end
  sub #(.NAME("top_inst")) u (.o());
endmodule
module sub #(parameter NAME = "none") (output logic [8*4-1:0] o);
  assign o = "sub";
  wire [8*10-1:0] nm = NAME;
endmodule
