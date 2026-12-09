interface types;
  typedef logic [3:0] nib_t;
endinterface
module child (types t, input logic [7:0] in1, output logic [3:0] y1);
  typedef t.nib_t nib_t;
  function automatic logic [3:0] f(input logic [7:0] x);
    return nib_t'(x[3:0]);
  endfunction
  assign y1 = f(in1);
endmodule
module top (input logic [7:0] in1, output logic [3:0] y1);
  types t();
  child c (.t(t), .in1(in1), .y1(y1));
endmodule
