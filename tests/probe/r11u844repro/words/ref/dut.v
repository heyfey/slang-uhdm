module m_net(output o);
  wire ref;
  assign ref = 1'b1;
  assign o = ref;
endmodule
module m_var(output reg o);
  reg ref;
  initial begin
    ref = 1'b0;
    o = ref;
  end
endmodule
module m_port(input ref, output o);
  assign o = ref;
endmodule
module m_param(output [3:0] o);
  parameter ref = 4'd3;
  assign o = ref;
endmodule
module sub(output o);
  assign o = 1'b1;
endmodule
module m_inst(output o);
  sub ref(.o(o));
endmodule
module ref(output o);
  assign o = 1'b1;
endmodule
module m_module(output o);
  ref u(.o(o));
endmodule
module m_func(output o);
  function ref;
    input a;
    ref = a;
  endfunction
  assign o = ref(1'b1);
endmodule
module m_task(output reg o);
  task ref;
    output x;
    x = 1'b1;
  endtask
  initial ref(o);
endmodule
module m_genvar(output [1:0] o);
  genvar ref;
  generate
    for (ref = 0; ref < 2; ref = ref + 1) begin : g
      assign o[ref] = 1'b1;
    end
  endgenerate
endmodule
module m_label(output reg o);
  initial begin : ref
    o = 1'b1;
  end
endmodule
