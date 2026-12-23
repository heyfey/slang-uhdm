package pk;
  typedef struct packed {
    logic en;
    logic [3:0] cfg;
  } s_t;
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef logic [3:0] v_t;
endpackage
interface ifc;
  pk::s_t [1:0] o;
  modport mp(output o);
endinterface
module c(ifc.mp p);
  if (1) begin : g
    assign p.o = '0;
  end
endmodule
module top;
  ifc i();
  c u(.p(i));
endmodule
