class packer;
  bit [7:0] last;
  extern function bit [7:0] pack(bit [7:0] v);
endclass
function bit [7:0] packer::pack(bit [7:0] v);
  bit [7:0] acc;
  acc = 8'h0;
  acc[3:0] = v[3:0];
  if (acc != 8'h0) last = acc;
  return acc;
endfunction
module dut (output logic [7:0] o);
  packer p;
  initial begin
    p = new;
    o = p.pack(8'h5);
  end
endmodule
