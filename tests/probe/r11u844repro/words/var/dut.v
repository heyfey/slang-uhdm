module m_net(output o);
  wire var;
  assign var = 1'b1;
  assign o = var;
endmodule
module m_var(output reg o);
  reg var;
  initial begin
    var = 1'b0;
    o = var;
  end
endmodule
module m_port(input var, output o);
  assign o = var;
endmodule
module m_param(output [3:0] o);
  parameter var = 4'd3;
  assign o = var;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub var(.o(o));
endmodule
module var(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  var u(.o(o));
endmodule
module m_func(output o);
  function var;
    input a;
    var = a;
  endfunction
  assign o = var(1'b1);
endmodule
module m_task(output reg o);
  task var;
    output x;
    x = 1'b1;
  endtask
  initial var(o);
endmodule
module m_genvar(output [1:0] o);
  genvar var;
  generate
    for (var = 0; var < 2; var = var + 1) begin : g
      assign o[var] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : var
    o = 1'b1;
  end
endmodule
