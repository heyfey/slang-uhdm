module m_net(output o);
  wire context;
  assign context = 1'b1;
  assign o = context;
endmodule
module m_var(output reg o);
  reg context;
  initial begin
    context = 1'b0;
    o = context;
  end
endmodule
module m_port(input context, output o);
  assign o = context;
endmodule
module m_param(output [3:0] o);
  parameter context = 4'd3;
  assign o = context;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub context(.o(o));
endmodule
module context(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  context u(.o(o));
endmodule
module m_func(output o);
  function context;
    input a;
    context = a;
  endfunction
  assign o = context(1'b1);
endmodule
module m_task(output reg o);
  task context;
    output x;
    x = 1'b1;
  endtask
  initial context(o);
endmodule
module m_genvar(output [1:0] o);
  genvar context;
  generate
    for (context = 0; context < 2; context = context + 1) begin : g
      assign o[context] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : context
    o = 1'b1;
  end
endmodule
