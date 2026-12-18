
pub const Vertex = struct {
    Math::Vec3 position;
    float u, v;
};

typedef struct {
    Vertex* vertices;
    size_t vertex_count;
    unsigned int* indices;
    size_t index_count;
} Mesh;
