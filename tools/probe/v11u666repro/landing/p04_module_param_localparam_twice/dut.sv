module ch #(parameter logic [7:0] P = 8'h3C)(output logic [1:0] y);
  localparam logic [7:0] L = 8'h0F;
  function automatic logic h(input logic v);
    return v;
  endfunction
  assign y[0] = h(P[2]);
  assign y[1] = h(L[1]);
endmodule
module top(output logic [1:0] o, output logic [1:0] p);
  ch c0 (.y(o));
  ch #(.P(8'hFF)) c1 (.y(p));
endmodule
