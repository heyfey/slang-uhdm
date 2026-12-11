module m #(parameter [7:0] P = {4'b1???, 4'h0}, parameter [1:0][3:0] Q = {4'b??00, 4'h1}) (output logic o);
  localparam [7:0] L = {4'b1?1?, 4'hf};
  assign o = 1'b0;
endmodule
module mid (output logic o);
  m #(.P({4'b01??, 4'h2})) u(.o(o));
endmodule
module top(output logic [5:0] o);
  m u0(.o(o[0]));
  m #(.Q({4'b1???, 4'b0??0})) u1(.o(o[1]));
  mid a(.o(o[2]));
  mid b(.o(o[3]));
  for (genvar k = 0; k < 2; k++) begin : g
    m #(.P({4'b???1, 4'h3})) u(.o(o[4 + k]));
  end
endmodule
