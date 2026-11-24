// enum declared in an interface and a function scope
interface ifc;
  typedef enum logic [2:0] { X0 = 3'(1), X1 = 3'(6) } x_t;
  x_t v;
endinterface
module top(output logic [2:0] o, output logic [2:0] q);
  ifc i();
  function automatic logic [2:0] f();
    typedef enum logic [2:0] { F0 = 3'(5), F1 = 3'(2) } f_t;
    f_t t;
    t = F0;
    return t;
  endfunction
  assign i.v = i.X1;
  assign o = i.v;
  assign q = f();
endmodule
