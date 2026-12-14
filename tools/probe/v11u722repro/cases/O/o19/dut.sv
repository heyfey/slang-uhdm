module leaf #(parameter logic [3:0][1:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o);
  localparam logic [3:0] K = 4'h5;
  function automatic logic [3:0] f(input logic [3:0] a); return a + 4'h1; endfunction
  localparam logic [3:0][1:0] T = {(K > 1) ? K[3:0] : 4'h2, 4'h5};
  leaf #(.P(T)) u (.o(o));
endmodule
