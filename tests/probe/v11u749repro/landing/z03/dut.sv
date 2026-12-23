module leaf (input logic clk);
  interface class cmd_if;
    typedef int arg_t;
    pure virtual function void exec(arg_t a);
  endclass
  class cmd implements cmd_if;
    virtual function void exec(cmd_if::arg_t a);
    endfunction
  endclass
  cmd c;
  initial c = new;
endmodule
module top (input logic clk);
  leaf u0 (.clk(clk));
  leaf u1 (.clk(clk));
  if (1) begin : g
    leaf u2 (.clk(clk));
    interface class gen_if;
      typedef logic [1:0] two_t;
      pure virtual function void g2(two_t t);
    endclass
    class gen_c implements gen_if;
      virtual function void g2(gen_if::two_t t);
      endfunction
    endclass
  end
endmodule
