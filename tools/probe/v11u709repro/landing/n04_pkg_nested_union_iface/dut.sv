package pk;
  typedef struct packed { logic [3:0] idx; logic [7:0] start_addr; } rule_s;
endpackage
interface ifc #(parameter type w_t = logic [3:0],
                parameter type pay_t = struct packed { w_t a; w_t b; });
  pay_t p;
  w_t   s;
  assign s = p.a ^ p.b;
endinterface
module gc #(
  parameter type addr_t = logic,
  parameter type rule_t = pk::rule_s,
  parameter type inner_t = struct packed { addr_t lo; addr_t hi; },
  parameter type wrap_t = struct packed { inner_t in; logic v; },
  parameter type u_t = union packed { logic [7:0] raw; struct packed { logic [3:0] h; logic [3:0] l; } nib; }
) (input rule_t r_i, input wrap_t w_i, input u_t u_i,
   output logic [3:0] o, output addr_t lo_o, output logic [3:0] h_o);
  assign o = r_i.idx;
  assign lo_o = w_i.in.lo;
  assign h_o = u_i.nib.h;
endmodule
module top (input logic [11:0] r, input logic [2:0] w0, input logic [16:0] w1, input logic [7:0] uu,
            output logic [3:0] o0, o1, output logic [3:0] og [2],
            output logic l0, output logic [7:0] l1, output logic [7:0] lg [2],
            output logic [3:0] h0, h1, output logic [3:0] hg [2]);
  ifc i0 ();
  ifc #(.w_t(logic [7:0])) i1 ();
  gc u0 (.r_i(r), .w_i(w0), .u_i(uu), .o(o0), .lo_o(l0), .h_o(h0));
  gc #(.addr_t(logic [7:0])) u1 (.r_i(r), .w_i(w1), .u_i(uu), .o(o1), .lo_o(l1), .h_o(h1));
  for (genvar k = 0; k < 2; k++) begin : g
    gc #(.addr_t(logic [7:0])) u (.r_i(r), .w_i(w1), .u_i(uu), .o(og[k]), .lo_o(lg[k]), .h_o(hg[k]));
  end
endmodule
