module m_net(output o);
  wire type;
  assign type = 1'b1;
  assign o = type;
endmodule
module m_var(output reg o);
  reg type;
  initial begin
    type = 1'b0;
    o = type;
  end
endmodule
module m_port(input type, output o);
  assign o = type;
endmodule
module m_param(output [3:0] o);
  parameter type = 4'd3;
  assign o = type;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub type(.o(o));
endmodule
module type(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  type u(.o(o));
endmodule
module m_func(output o);
  function type;
    input a;
    type = a;
  endfunction
  assign o = type(1'b1);
endmodule
module m_task(output reg o);
  task type;
    output x;
    x = 1'b1;
  endtask
  initial type(o);
endmodule
module m_genvar(output [1:0] o);
  genvar type;
  generate
    for (type = 0; type < 2; type = type + 1) begin : g
      assign o[type] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : type
    o = 1'b1;
  end
endmodule
