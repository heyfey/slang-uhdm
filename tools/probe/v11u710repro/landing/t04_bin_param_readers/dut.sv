package pk;
  typedef struct packed { logic [2:0] hi; logic [1:0] lo; } s_t;
  function automatic logic [4:0] sum(int unsigned w);
    automatic logic [4:0] s;
    s = '0;
    for (int unsigned f = 0; f < 5; f++) s[f] = (f < w);
    return s;
  endfunction
endpackage
interface ifc;
  localparam logic [4:0] X = pk::sum(2);
  logic [4:0] v;
  assign v = X;
endinterface
module leaf #(parameter logic [4:0] P = pk::sum(3)) (
  output logic [4:0] o, output logic [7:0] w, output pk::s_t s);
  localparam logic [4:0] Q = pk::sum(1);
  localparam pk::s_t R = pk::sum(4);
  assign o = P;
  assign w = Q;
  assign s = R;
endmodule
module top (output logic [4:0] o0, o1, o2, og [2], output logic [7:0] w0, w1,
            output pk::s_t s0, s1, output logic [4:0] x, y, z);
  localparam logic [4:0] X = pk::sum(4);
  localparam logic [4:0] Y = pk::sum(2);
  localparam logic [4:0] Z = pk::sum(5);
  assign x = X;
  assign y = Y;
  assign z = ~Z;
  leaf u0 (.o(o0), .w(w0), .s(s0));
  leaf #(.P(pk::sum(1))) u1 (.o(o1), .w(w1), .s(s1));
  leaf #(.P(X)) u2 (.o(o2), .w(), .s());
  for (genvar i = 0; i < 2; i++) begin : g
    localparam logic [4:0] G = pk::sum(i + 1);
    assign og[i] = G;
  end
  ifc i0 ();
endmodule
