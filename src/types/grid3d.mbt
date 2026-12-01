///|
/// Grid3D — 多層グリッド
pub(all) struct Grid3D {
  width : Int32
  height : Int32
  depth : Int32
  layers : Array[Grid2D]
}

///|
pub fn Grid3D::make(
  width : Int32,
  height : Int32,
  depth : Int32,
  fill : Tile,
) -> Grid3D {
  let layers : Array[Grid2D] = []
  for _i in 0..<depth {
    layers.push(Grid2D::make(width, height, fill))
  }
  { width, height, depth, layers, }
}

///|
pub fn Grid3D::get_layer(self : Grid3D, z : Int32) -> Grid2D {
  self.layers[z]
}

///|
pub fn Grid3D::get(self : Grid3D, x : Int32, y : Int32, z : Int32) -> Tile {
  self.layers[z].get(x, y)
}

///|
pub fn Grid3D::set(
  self : Grid3D,
  x : Int32,
  y : Int32,
  z : Int32,
  tile : Tile,
) -> Unit {
  self.layers[z].set(x, y, tile)
}

///|
/// 6方向隣接: 上下左右 + 上層/下層
pub fn Grid3D::neighbors6(
  self : Grid3D,
  x : Int32,
  y : Int32,
  z : Int32,
) -> Array[(Int32, Int32, Int32)] {
  let result : Array[(Int32, Int32, Int32)] = []
  let dirs : Array[(Int32, Int32, Int32)] = [
    (-1, 0, 0),
    (1, 0, 0),
    (0, -1, 0),
    (0, 1, 0),
    (0, 0, -1),
    (0, 0, 1),
  ]
  for d in dirs {
    let nx = x + d.0
    let ny = y + d.1
    let nz = z + d.2
    if nx >= 0 &&
      nx < self.width &&
      ny >= 0 &&
      ny < self.height &&
      nz >= 0 &&
      nz < self.depth {
      result.push((nx, ny, nz))
    }
  }
  result
}

///|
pub fn Grid3D::to_ascii(self : Grid3D, layer_idx : Int32) -> String {
  self.layers[layer_idx].to_ascii()
}
