module rep #(parameter int W = 32, parameter logic [3:0] NIB = 4'h9)
  (input logic sel, output logic [63:0] o [10], output logic [127:0] wide, output logic [7:0] m);
  logic [7:0] mod_net;
  assign mod_net = {{7{1'b1}}, 1'b0};
  assign m = mod_net;
  for (genvar k = 0; k < 1; k++) begin : g
    logic [W-1:0] cmp;
    logic [7:0] b8;
    logic [32:0] b33;
    logic [63:0] b64;
    logic [64:0] b65;
    logic [127:0] b128;
    logic [7:0] two;
    logic [7:0] nest;
    logic [7:0] par;
    logic signed [7:0] sg;
    logic [7:0] mix;
    assign cmp = {{(W-1){1'b1}}, 1'b0};
    assign b8 = {{7{1'b0}}, 1'b1};
    assign b33 = {{32{1'b1}}, 1'b0};
    assign b64 = {{63{1'b1}}, 1'b0};
    assign b65 = {{64{1'b1}}, 1'b0};
    assign b128 = {{127{1'b1}}, 1'b0};
    assign two = {{3{2'b10}}, 2'b01};
    assign nest = {{2{{2{1'b1}}, 2'b00}}};
    assign par = {{2{NIB}}};
    assign sg = {{4{1'b1}}, 4'sd3};
    assign mix = {{4{sel}}, 4'h5};
    assign o[0] = 64'(cmp);
    assign o[1] = 64'(b8);
    assign o[2] = 64'(b33);
    assign o[3] = b64;
    assign o[4] = b65[63:0];
    assign o[5] = 64'(two);
    assign o[6] = 64'(nest);
    assign o[7] = 64'(par);
    assign o[8] = 64'(sg);
    assign o[9] = 64'(mix);
    assign wide = b128;
  end
endmodule
module top (input logic sel, output logic [63:0] a [10], b [10], output logic [127:0] wa, wb, output logic [7:0] ma, mb);
  rep r0 (.sel(sel), .o(a), .wide(wa), .m(ma));
  rep #(.W(16), .NIB(4'h6)) r1 (.sel(sel), .o(b), .wide(wb), .m(mb));
endmodule
