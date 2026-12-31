// K3: a class extends a class no file declares and calls super.new
class c extends bar;
  int x;
  function new();
    super.new();
  endfunction
endclass
