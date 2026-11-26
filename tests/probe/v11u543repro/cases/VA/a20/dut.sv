// single sibling: an unnamed if with one unnamed child, a variable inside the child
module dut(input logic x, output logic o);
  if (1) begin
    if (1) begin
      logic w;
      assign w = x;
      assign o = w;
    end
  end
endmodule
