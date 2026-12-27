module m_net(output o);
  wire final;
  assign final = 1'b1;
  assign o = final;
endmodule
module m_var(output reg o);
  reg final;
  initial begin
    final = 1'b0;
    o = final;
  end
endmodule
module m_port(input final, output o);
  assign o = final;
endmodule
module m_param(output [3:0] o);
  parameter final = 4'd3;
  assign o = final;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub final(.o(o));
endmodule
module final(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  final u(.o(o));
endmodule
module m_func(output o);
  function final;
    input a;
    final = a;
  endfunction
  assign o = final(1'b1);
endmodule
module m_task(output reg o);
  task final;
    output x;
    x = 1'b1;
  endtask
  initial final(o);
endmodule
module m_genvar(output [1:0] o);
  genvar final;
  generate
    for (final = 0; final < 2; final = final + 1) begin : g
      assign o[final] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : final
    o = 1'b1;
  end
endmodule
