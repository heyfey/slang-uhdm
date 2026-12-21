package hp;
  typedef struct packed {
    logic       a;
    logic [2:0] n;
  } e_t;
  parameter e_t EA = '{a: 1'b0, n: 3'd3};
  parameter e_t EB = '{a: 1'b1, n: 3'd5};
endpackage
package ip;
  import hp::*;
  parameter e_t LOC = '{a: 1'b1, n: 3'd5};
  function automatic logic pick(e_t v);
    return v.a;
  endfunction
endpackage
module r_one import hp::*; (output logic o);
  assign o = EA.a;
endmodule
module r_two (output logic [2:0] o);
  assign o = hp::EB.n;
endmodule
module via import ip::*; (input logic [3:0] i, output logic o);
  assign o = pick(i) ^ LOC.a;
endmodule
module w_mod (input logic [3:0] i, output logic o);
  function automatic logic wf(hp::e_t   x);
    return x.a;
  endfunction
  assign o = wf(i);
endmodule
module top (input logic [3:0] i, output logic [5:0] o);
  r_one u1 (.o(o[0]));
  r_two u2 (.o(o[3:1]));
  via   u3 (.i(i), .o(o[4]));
  w_mod u4 (.i(i), .o(o[5]));
endmodule
