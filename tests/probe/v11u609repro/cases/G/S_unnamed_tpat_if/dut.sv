module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  task automatic g(input logic [2:0] a);
    q = a;
  endtask
  typedef struct packed {logic [2:0] a; logic [2:0] b;} s_t;
  s_t sv;
  task automatic gs(input s_t a);
    q = a.a;
  endtask
  task automatic t(input logic [7:0] v, output logic [2:0] r);
    r = 3'b0;
    begin
      logic [2:0] e;
      begin
        e[0] = v[1];
        if (sv == s_t'{e, 3'b0}) r = 3'b1;
      end
    end
  endtask
  logic [2:0] oo;
  initial t(d, oo);
  assign o = oo;
endmodule
